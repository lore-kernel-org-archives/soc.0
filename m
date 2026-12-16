Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435035;
	b=tkhHeECtTeS+7q/HZE5A4fMS2bwLDNDZ1FKGpghbYj4mrROeNdixMlCv94A3goyNfesV
	 an8KxvOxFMfmfNSt7S79Au+rCdnLUZoHm5r3SiqxBrRdUUWFbAi7spOP6scHOtdVfAbPX
	 +vS0/5nQSID0KAyhCt+Ac1KBGF2tnDfrFh37XPE8CMmOf2Z30j3Wtww+TwmLNA2A2wiWl
	 qZLhocFirTwdtNvqi2TL73IzlSgU0T5RqU+tJR8yGBtwl3knDxCjqYhsNwMRkojG6/1Nn
	 XA5KA8pyvqB7uqlZTEdAfkWIl2MhmSvsg/kUmVWW0n+HH1DXgdDuzvaYq7vjzIEi1xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435035;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=zjEKV8MA+yEWjPtt3P37pIUYrwxunwEYhTqIVkei+vw=;
	b=ot8C9pOUVHElOot6e/uHPaLK58CyS/Ct4+W/jmRQ/YPi62DQT8ZMaEptKtqBRc8PLWp6
	 Osa2q6FvveSXUv0x+jmfg5KAHyct2wMq/xgMzclv/YMF/AatlsEHqNY8h5noqyxRFfJA+
	 4LT8/jMU4CVc2QSL1xZJhont2SEQ3qdvh+F2AK6D0sQ9CtjQ2eLPCmWyvUfnbzvqiIl0R
	 85XUqgWV5IQf+YHjusJ8sc6oa78sewswpc6I3Hl1oeoZBzTOFPFpdq+tPsTbO3O83qXbA
	 SLMIOs3+ZAK0LWAkV8MRUdx8f30p4YdIFR9b0yjQ3Zw06id9owjy+GELhZYvcXnY6RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAut2hU3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8381606A32F
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAut2hU3
Received: by smtp.kernel.org (Postfix)
	id BED251F00936; Wed, 16 Dec 2026 15:30:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C811F01565;
	Wed, 16 Dec 2026 15:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435035;
	bh=zjEKV8MA+yEWjPtt3P37pIUYrwxunwEYhTqIVkei+vw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mAut2hU3RPPeLcf9UxkEcnn9x5xkAwirW5X9fN+uLM5vqWCx/Ztdm906zMoXNTjgn
	 R8yXgy2mAIr4QMLlsPG3GR+gV169JbOoNW6rlko62wWaAtCVvoZ/TxH+M8VNVos+tM
	 +z3P8lYjE8g0ThxmG/QSUKIZw4c9MIp+TFZamLLtuYNtdgP/wxFzot0/HIalTK+NXG
	 y6QdOhMoIl4pMS29KvnhJMwu8nTQWQTNA7pGn5zEjdyxSVBsCPhyF/LfcMx1hD59Wn
	 wrxjDf8ch+L8xJuT0qRD2aMDW07L6Qn/+Ap0ibN6UeS0iFnsi5W5k1liAjjNM1X6hG
	 VH/dPIK4er1jw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A7A3808236;
	Wed, 16 Dec 2026 15:30:35 +0000 (UTC)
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
Subject: Re: [GIT PULL] ARM: soc: omap updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743503414.1240647.13217932957976125438.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:34 +0000
References: <7h1p7sonmy.fsf@baylibre.com>
In-Reply-To: <7h1p7sonmy.fsf@baylibre.com>
To: Kevin Hilman <khilman@baylibre.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon, 07 Dec 2026 12:13:09 -0800 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/soc-signed
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] ARM: soc: omap updates for v7.5
    https://git.kernel.org/soc/soc/c/d865c13cb9c4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



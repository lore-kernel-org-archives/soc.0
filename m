Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677241;
	b=S8gJVlFmEvBcnORB7NVnP23b/gIuP0rO2vvwYCd970GVfzVN/1/+cxds/wLBchplzzpv
	 sCYOHhno8oPXsiDbp90UMWKLq5Y3cSe2v4M/Eec0aiqnyoW1q09m5WWKXHohDrmHce3I7
	 PPJ86ACIdt0uGZOZpWQdXaYFRWM5Nvi8Pq71gJK1kzpkMTeyac+8Ht+D7hhr7IsbbghUG
	 YDAn8wV3kS59d6ZnYzMvvWOKPxvp8Y86c5baKmtVuvLC0UPaWUfm3y1wFgyMcwjdJZLfH
	 Kf8lnyCfQpsfPVACG1ztz96RBBKHBF4x7ma3cQE+XCeyRjuQ6KtTiSZi5tlw0YI2JNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677241;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=NLV7j24vHIXg9P0w2ICRAVokcuNWlY2SiZOTMT69TXg=;
	b=Dm0mcHZVhJQN462dID0myUFrMtBqqkKaAfvcUIT6adP46TT7ccaf7+rkP+9AybCpmlKn
	 CEGM1dqhi14tocAqu9iXu7gRyWp5BGNZy6osioSg7gFv+PfAUqkrNOLDpuUZKzTpk093k
	 4CfRcOBOqpnNoYpd2y3fJ0WlMhL0k2Maf/51Fw2pKvLm0Av9imFUx9lW/YmRcsYC8bM92
	 ADXN2HqqC0gGWKvkfEG0Eqo9VtxAEh3hOk49TitBVC43ha/DhtA3CLFTkTEYCiDoOC0JI
	 8jsy4je1IWBn9kFqaoekRIs4pJ4Bqu5C6cxMRMgqtoZ9QdxQYCVjflOVu6e0HqmSbgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhuRhyIE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E38606A31D
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhuRhyIE
Received: by smtp.kernel.org (Postfix)
	id 3BD871F00A15; Mon,  7 Dec 2026 21:00:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252221F0093B;
	Mon,  7 Dec 2026 21:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677241;
	bh=NLV7j24vHIXg9P0w2ICRAVokcuNWlY2SiZOTMT69TXg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nhuRhyIEtP8apTWk1hAfSsBNNLsMqNX0+KUAwYGB+MRgiuo/c/OqcOZCVnSwxdl0s
	 O7MMwqGUjgN07U0g5h4fZ9SxTX/74f932a4j+ewmarrGfCpyLwSURfDUm4rHtnLfxI
	 MAP8feyOG3XyIDeNxt48/ohPjNt7+RbxDpUoSXnHJC3isLkkEprMndwuXzE7vLUVCt
	 o4F3PpGg3FE5rUhLo7UW5etnwhwqRmxgrfsjPjM4xnz2S3Zumo8KA3d6L9mB9vvj8O
	 wq2rg2cI0GCmE0OA3QdyIIHBFGFhyXMasteFrWJVueUxMw5ls6LovCNjNeRpieZcYc
	 9bGMhVQieNPzA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA85380044D;
	Mon,  7 Dec 2026 21:00:41 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/2] soc/tegra: Fixes for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667723964.252489.13223777541944410198.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:39 +0000
References: <20261207130458.1402943-1-thierry.reding@kernel.org>
In-Reply-To: <20261207130458.1402943-1-thierry.reding@kernel.org>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon,  7 Dec 2026 14:04:55 +0100 you wrote:
> From: Thierry Reding <thierry.reding@gmail.com>
> 
> Hi ARM SoC maintainers,
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/2] soc/tegra: Fixes for v7.4
    https://git.kernel.org/soc/soc/c/06ccd4fd3ea0
  - [GIT,PULL,2/2] arm64: tegra: Fixes for v7.4
    https://git.kernel.org/soc/soc/c/21e896692e1d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



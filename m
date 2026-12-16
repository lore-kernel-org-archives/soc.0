Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430811;
	b=5Jn+ytT8HYN769c2TQOUW1cYu9xIIuyS15YiOgVQ+OlvxXGTZENvM+DKIuKbfD0k+EB7
	 MaHAFYCVvpmsQhiY70NCUDVidkB76VZyxanbSTVtkFLfRC1oIS8IBqsn1iIDJMfEjUqC7
	 3B0ZnNXF0+AkejCQrQ97z/cE+r4m2gvSsnkaWfokS4fAswiQiTSB/XskeCtoWHyJ28dlK
	 FqAPsx8pkfKSZAQ8tDEIUriaSW2TN6KrH920kI14kpfCYaxg1rkfmauAVoTU6KllDyWFo
	 Re2B2VTm/mkQzIG3ZqVfgOoAKaFETfJK2mEQI6WeAyAbkQzUevkNYBISd0Lj5bb60UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430811;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=g3llMhkQidMQzlH+gjRdw6Boa2lTl2xqtVrZzKM8FQc=;
	b=rxWETnH+gIpe9lv5fvQMKrP+n9p78hcN6SXiKze5J/LN48A9nTirvsljxKiF66hZe7K0
	 vl08cYozg2fs2Crfuy2Y9VLCxxWvSExHlvFZm7Ltavsg/BAPvFaluGhYNVUyTtaZ114j7
	 xogiCCpcx98ts8cNTHoK5gKJO16LHSaiOwu2WK3n7opELTjU9BTZG17ZWk2CZT6OYowlb
	 fJch7bI7M4BzDZUTcbnu07ZhKDWDZC5QhvsBU+2kAqpDzBwEDNwfBloSQ8PqQtXHN7RrJ
	 A/tcIxlPe8cjoClRtXeB7MW+Rdh2i/hufSpokoY50fQE0J8cSmUFmydQexu/EhXVtjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkwmeqGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3209606A327
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 14:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkwmeqGj
Received: by smtp.kernel.org (Postfix)
	id 7AE1B1F0156A; Wed, 16 Dec 2026 14:20:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 641D31F01569;
	Wed, 16 Dec 2026 14:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430811;
	bh=g3llMhkQidMQzlH+gjRdw6Boa2lTl2xqtVrZzKM8FQc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gkwmeqGj1N8b8lfd9G1FrxPH3C+IOU+eCu4WabZ0gMXVSR9/xchd4s/wX8CsfofOr
	 J0ytukDAoYs/mC/Qw/fNYI3w+XfvtH9Quc3oHNbwHZ4cFINi50tiryioi4LjKSTykQ
	 FkJFU1pXjN40unUrv2zhDp8fOaGcNqW+QljIJLjK5iPEIZxOOpoPocE0TbBSrybHzN
	 PlHpNoUl6TFj8EkYGN9l1YC2tGVVunjgn+ZCGx5SWH2HbO5I7Jiic4mCHmGRa2YrnG
	 368ZfxBX9gfDQ21Gk7hXSrfXHN7wwYfuRSDQOE8hxfaSgL0EeFs7NpwSXDKVuOq+Cz
	 SSW9TtbyRs7Pw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59936392EE0D;
	Wed, 16 Dec 2026 14:20:11 +0000 (UTC)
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
Subject: Re: [GIT PULL] One more Arm64 DeviceTree fix for 7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743080989.1194160.11853741066267211928.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 14:20:09 +0000
References: <20261211033918.825137-1-andersson@kernel.org>
In-Reply-To: <20261211033918.825137-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 21:39:17 -0600 you wrote:
> The following changes since commit 67b58fac77db8d2653e53266f62964cba96397fb:
> 
>   arm64: dts: qcom: ipq6018: Drop undocumented 'qcom,ipq6018-wcss-pil' (2026-11-07 18:49:24 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-fixes-for-7.4-2
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] One more Arm64 DeviceTree fix for 7.4
    https://git.kernel.org/soc/soc/c/c5b326c93820

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



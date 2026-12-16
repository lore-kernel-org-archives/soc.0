Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435026;
	b=DSyRw8TYAEYARlB/wWbEWcxFCxjVmYmTQZa32OoIQrcZKbXpT5AhBg2Qc5sSDD6qhDq5
	 BzeD+AbjgM1jXergeG7nym7WP/Dms3yciCcsPv1Dtn7KnksFRU15GZgrU0FXs4WYiEQkP
	 csTK9S/fwnZcrXT9/fZs3Hhsa29hw/zSrj7VF33nk8bEn/HSn8VUH1t7IfSfsR2BTLB7g
	 D8v0hwZ2CwelhwVcB41MVhyVoecz3rX9uQS6ZB9CX/qwxkG2aA58KloDcEmDIBe+ukPKH
	 0imECCUSuEkPlMrxLeuLbAUZBzcY/yxHVQXcnBwiUhC2JUDcXxT0/9Zd/UKWUmm6qGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435026;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=I6kswnRRIEPNoBwStkaH4bISWlMOghUItj4C37L1clk=;
	b=Vcqq681q3AkPkMjUXEmAlBm9JoFweJaM8+vfaNUbjkQPaeBgDwkHUhGSgTscdhI4R2+7
	 yBM3LUdNG+WWOSEbUqWBRwQB16cGI/1UO/RvuX4Nyo1aZNQF4/H5lAkwPQRnrRlx+xfF+
	 nMVbyefJEEDzVOWrKYMpM7vA9EVuDuiARIlJRXziFsKkJhwlmIywggZNr59OUud7PKz0M
	 Q1LTK3DR09QTT10/Fb9WlMN7q1sPRVdm9QxYMFZ89o3TS+l5tJ/5UaXPAId/MT0KyL+Ta
	 eUro3r00O74Y9mR1k266L6UZiIlkDD4Lt1iHg1fC1kUFAQKyqxTiJM75TaDpB2NsLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzR05CxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C9E606A324
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzR05CxD
Received: by smtp.kernel.org (Postfix)
	id B83CE1F01572; Wed, 16 Dec 2026 15:30:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07861F01562;
	Wed, 16 Dec 2026 15:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435026;
	bh=I6kswnRRIEPNoBwStkaH4bISWlMOghUItj4C37L1clk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=TzR05CxDxPiYnPxXGdAqr79bojutylq9k+AuNOP/J4aAUdRa/75FMERXJ35jaO3G9
	 /raJUqbmim8XiY4Oyt9bfwSq9YADTqdVFBr15xtAgmXoazyRLBUD+DWwezcEISfg9t
	 TRs9fqSp25Wcq6+v/nl3acY9MSKGDoz0agV5FVn2bmt/J6f8kI4au0YM2Co2eQsgNB
	 nvlo8sEQWuw1P4ydKimwkZWAJPXun1mfXE7SQg8h8DvjcSKRIqyU3NQV/BjzYmSQvF
	 oUHmn0es/Rlx5ac73sC+OwRu5AvkEBeSiDQT4Jzgpf17zKkHggjYi6/CE5r4LjJSER
	 YKftI3KT+PUsg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AC33808236;
	Wed, 16 Dec 2026 15:30:26 +0000 (UTC)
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
 <179743502514.1240647.17684754747196225707.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:25 +0000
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
    https://git.kernel.org/soc/soc/c/f40cd9d86b8a
  - [GIT,PULL,2/3] arm64: dts: samsung: for v7.5
    (no matching commit)
  - [GIT,PULL,3/3] ARM: dts: samsung: for v7.5
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



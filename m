Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438717;
	b=0rB+3WjEwMbd6Pa3xDg5RsyOuNSyCsFoOC3WxvU/fPnHFZksyh8c/yBzdJxsH10VlpRQ
	 7VQRsHjE8Zbhg4fv0/TqrdbgePxCq0qxSZ1mMjVpVsn5Jf8/WcJULfH2a+sKT1a57psyY
	 8+qzPdDBW2J85NRJ+K7cNeo0nmz+VAphLwhNOMs9cbCQpR4uG+XvaoqZ2iC7jL203UOqh
	 UnQD0Ane6Fe4rxMoNi7k25F6gy9wcKRbqBxWIXGt6kAj5HoedMU5HctTs0FgKPCRV7sMG
	 eNHnll4DtCkwjOEqKhova2Ulru7NrplhGf600PU9zSWyIMsb6sAAqRC6anexFL2YwsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438717;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=pHbLvr4yN9T/vvZuv3GqAvHpTHhMoFG4VViH2KYKoZo=;
	b=lE9EJ0gyxvR0N3YtI5jeYnV8/+myE0O48z2x98BmP3ihokLQo7reMREazRiCqLCARaDa
	 2R9eBnLKwgDYqZHRbJflpTYWq7cC0jU04t079ILKGCkKLUpaQ8cRglxf5c2rhUHq5zGqA
	 CU1DI6cqDH1uwVcw56yUYLXyKdsQnNb5Rlp2tt1Wl+23AUdcXoPoZuZ1mb9y0Isw3QJtX
	 hYLHbr0fqTG/W5Sypb96J0lhNjiE2AUSfCbrTunDpfNZabv2QVemfZiACjr7oOjGZORpG
	 yg/FMPgirvA6AFsw0NQMxPDzAC3ev438Nl7rr1wUBiEDL34LCi7pknxd8Jb/OfbAClA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBrvR20Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0DB606A322
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBrvR20Q
Received: by smtp.kernel.org (Postfix)
	id 3DF691F01572; Wed, 16 Dec 2026 16:31:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B231F01571;
	Wed, 16 Dec 2026 16:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438717;
	bh=pHbLvr4yN9T/vvZuv3GqAvHpTHhMoFG4VViH2KYKoZo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QBrvR20Q+TJbsy4ahSEaYh2SdZ2o9LlSRvmr/F/rUdwU6+usHbx1/2pWQbbq7NwRD
	 Wvl4k06u/37k6tiinEeeubGp+yezzRIGhYsqkf6lxsI+CpaftLxRqEr0kPBtYlSdJg
	 upxjzDhrJJI/5BClTPe7xP8xvfySaLylnhLTRyru3VAQ9ZrFWCP7ad36DMtePQ7gii
	 zSOSMkbVfySw7JR/Hc14+2i/LhOBYWe/C+Ce97bnm70zOcEtKinn5RSIaCMi/HDg2v
	 867AHkoPSd+3ZthzjmtdvdIZ/4yxlJFf6aERBD1/n1xurrtW2SCodLpKHKmL40XaSN
	 CEz4SBnK9DJug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9053808236;
	Wed, 16 Dec 2026 16:31:57 +0000 (UTC)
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
Subject: Re: [GIT PULL] Allwinner device tree changes for 7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743871564.1764740.70040055581227646.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:55 +0000
References: <ax5oW1ggS9xOpUb0@home.wens.tw>
In-Reply-To: <ax5oW1ggS9xOpUb0@home.wens.tw>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Sun, 13 Dec 2026 17:41:47 +0800 you wrote:
> This is a follow-up pull request containing initial support for the
> Allwinner A733 SoC.
> 
> The following changes since commit 36f8ec4c77f60c9303e96a8063d55ac467697648:
> 
>   arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and 3 LTS (2026-12-11 01:30:46 +0800)
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Allwinner device tree changes for 7.5
    https://git.kernel.org/soc/soc/c/f4e40316bf2c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460211;
	b=gfPNNHwbJYN0r9nXkHqiQT7XaR5HMXJYdfU6hlOlIwC3PWX9cUFzFcvF4+M1IwydxWMV
	 zkaIEc6hyodTdrjEwI8cNh0NCa1W3uSR0Xwy6Eo4lWT1MLUgn+J7SXY49h3ucLBzEsrkj
	 b9sFScpqX3W0CLyrvV3Qo5lAkkhEt5R1hyzKH1SY460REv+llJJzdKa5WumV3ZerGkSOs
	 dk4yGdoAjBY6VTC/ib7+1fejfh/0EImssOtEgbS+BiQ8BaMc2uu7ktvPBGr6vB1JedCEy
	 XDqEY1iqbj4ZtRskF7VL5+qFQDoffFZkHIX4ekESYu72lN4r4SKh9Pbc2BQ8tIh4beA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460211;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=11N9ZIxI7DEaW7bU0NtvqGyt8jgNMIrtGc6+Ll6u4ng=;
	b=c6wyQUawpb7jpaGmWJKqxK8ncHtEFz+XFF+KofFBYDx1uAatRCe6Y2AlZuwrHU0Nbmv1
	 jxHJz4g1kq0cL7NGgj2Ku0Kan4tFP7W9Cn9hBxVuu+SajjR7CDchKG8shSNDBdYAFn028
	 D21zuA349cYcjsafOw+pLT1vH8FW2uTrHAhjUZmu6ifB6XbgNCyrpUW6vfWKWKqbmRi4o
	 qedgkRMeYZ5FfwPs73zgml0qlcewxRnDVZ9FO5nZWsPWWM8EwSrvE7+9OVHBC5w3Jy5Yd
	 Ju/KT5EB3Hr5GcpItOHmum94FLVwfffe197HkfzN7fWs1Px5UUeAu4GtAlmHxxIC1gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jsp/Ds6f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB7F606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 22:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jsp/Ds6f
Received: by smtp.kernel.org (Postfix)
	id B49771F01568; Wed, 16 Dec 2026 22:30:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1631F01567;
	Wed, 16 Dec 2026 22:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460210;
	bh=11N9ZIxI7DEaW7bU0NtvqGyt8jgNMIrtGc6+Ll6u4ng=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Jsp/Ds6fZunkinHLqdob3RBbSElH510BlgXJ66KBTCKTNIvnnTs+JNDhuupVDSI1q
	 slVcucUUKcTCIK00dgeiLarZ26Doncrph53CC/7LL5jgwxjAo1yOWC6b/zsxpUqnwb
	 jJlvGeh7iqlSr+9VMCNjhPH4BQe0SoChVZOMyVkHRtYqVnDL/UA6oyWqWRz2eS6wOX
	 RfvMLjlG+AtafvJqRs++X+YyRF+EbPacLGX9liDB//hjKhV/1PgtWKbDp/kYALUgjT
	 wLx8yRObso6738xWuJuwOcaDIZGd1c/PwdADHwgZiDo7KkMnPNOsIrfbgMYnhLNwHz
	 mWt0GsUPvMQ7g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A6E3808236;
	Wed, 16 Dec 2026 22:30:10 +0000 (UTC)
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
Subject: Re: [GIT PULL] aspeed: Update MAINTAINERS for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179746020940.1970262.5507717639249356886.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 22:30:09 +0000
References: 
 <ee005aecde9266f9887b5d85c176bef268c42e6f.camel@codeconstruct.com.au>
In-Reply-To: 
 <ee005aecde9266f9887b5d85c176bef268c42e6f.camel@codeconstruct.com.au>
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Sat, 12 Dec 2026 17:42:12 +1030 you wrote:
> Hello SoC maintainers,
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] aspeed: Update MAINTAINERS for v7.5
    https://git.kernel.org/soc/soc/c/7260299209b0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



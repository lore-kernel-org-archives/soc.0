Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438698;
	b=Fya+pqiBlVlwaT3NTZdDtbeW+YQfoOoTHJE3th337WUltLswGVRMyVyhH+mVSqTZKy3k
	 vGGSBkM1FytFK59HcWnPbjPk+FQJIVf4yUT39InNtn0B0VI5zffePM3ATewaMuizXLXhj
	 1kx/O0MFKp195pI27vOxuEL3oSyoaKPL2MGNlY/fObKXpJ2DGEFdVebL2sSbymd0k3cXS
	 kS+2SSYISlvZ0eKRCygdubIEC/bzz4uPN7AQ7ze7qziD9MTj2pLAr7J5zDHsetxNQV/E5
	 JlorGpjTcgKTKOpv355cYPGph//9a5SWmq42WJVm+IZW8rxuJymtF/xXjqPBGpL7BcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438698;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=5G54BhVGUEV4zvU8aCHQpz5I9Z/6IsQvDwdJOcdofRY=;
	b=yzxlnJlHMCKJTaLyYl7oaeBLkUM2fqnbKXPfGDSXhsbqM6WhkOTh0TgFSM0H+OTVhU8F
	 V0SUrjRcVk/GZ/+BqZErFOxjfumQ5qcLrsnKE7UpgYE9qctTHBzwbyjewuztx/9YaaDdD
	 DEfaqXhR8WJcUKyvuYBGDb6m9INQlcKRxGTZu1CO4v9F25d4FC0K/c4MIXE8d4A9a4coC
	 BzBhj08asoKm9Xz8QjpmQp3kTUuHjF3HOkd69cvp7I9HMpaoiZShVFxtC87llvVwTUIE6
	 TZopEbr+A0DBZwEg1HA/L8xf1rInL46CBQkJraZsOt4erOUY56UfTuO81BM3enG+3cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rd7Sxb2n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A10F606A338
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rd7Sxb2n
Received: by smtp.kernel.org (Postfix)
	id B7F111F0156B; Wed, 16 Dec 2026 16:31:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A14771F0156A;
	Wed, 16 Dec 2026 16:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438697;
	bh=5G54BhVGUEV4zvU8aCHQpz5I9Z/6IsQvDwdJOcdofRY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Rd7Sxb2nVbxFYkB19tgXwzDczsKVF4MWHJa2e9+HmaXUe+r3Ad4ybvklFruGpLqJt
	 WePsdKhTObW3/x2PiQrbk79ezeDpXCCaKGNOEpa77hZky5dWnnmiuLdfi5ZChiOJ1J
	 4UWuLkxvkT6DOrr+pbWfu0J0pXnkixkatF7BBmhZK7LvwY+syNlUz9Vs4H2u9iYyet
	 ZxymU1gFaJcODl1tORfqwP98H14sZya9/ZUyHUWQAjNkKa3ZGjgVXuEUNhIgxIjqVp
	 dssiwGykbMX1ONfdVxgYndunrsWH4h3R6x9v0yYd1MIE6DunVdGID4bsdZTIfWv0gw
	 aU0Mi0ORowdeQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B333808236;
	Wed, 16 Dec 2026 16:31:37 +0000 (UTC)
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
Subject: Re: [GIT PULL] STM32 DT changes for v7.5#1
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743869614.1764740.1215093518052018571.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:36 +0000
References: <eb900fd7-d45a-4dd1-9fa7-cf711e4fd1ac@foss.st.com>
In-Reply-To: <eb900fd7-d45a-4dd1-9fa7-cf711e4fd1ac@foss.st.com>
To: Alexandre TORGUE <alexandre.torgue@foss.st.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 4 Dec 2026 14:13:55 +0100 you wrote:
> Hi ARM SoC maintainers,
> 
> Please consider this first round of STM32 DT changes for v7.5 cycle.
> 
> Thanks
> Alex
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] STM32 DT changes for v7.5#1
    https://git.kernel.org/soc/soc/c/a657534c74b5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438729;
	b=34+Hh8/cDuwnrq3dtlka8khncERGCcOXgb4GWAF8TYqnUOg8z7q2V3WMbkbiFykbCTon
	 T7EmLxe4OUWGXPu8sSnJdXAfCorwZXChoY0wtLJq1RZBUVBwAP9eSeSg6GsrDInT7QDO3
	 0499fqpA57lIboPUpYdYskW1H6j6bi0x6npIce++/e5Tz/bR/c97ytJvZlK9qsCA8w8he
	 VLHgw+r4SV2xuZ7dmnreYg9PIg2BnRfPmUn3/BFYGcUkZk1/cAlhrt4dzdeiauhQ1SxwR
	 SlusmYaJpX12VlNLsfCpiaNl/UybBcpE5NyVgYLMvq70N36cDF7Zx2isQN4QwEdniVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438729;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=KwKNNy7gQMGh5iME08lP/1abrfXv6JRUEvJFapPJf5Q=;
	b=AufROjmyI9eIhmSEUx0gqPQKaLKF29mHlpy7PSFJM5FJ+PaT16qxUYkI/qP4EvE3D69g
	 3OIwVxnQ8PpK6sfZpqsSsXx7Nct6kneTXL2Em+u/jKQ02Bd2Qjx3Pmcg8ScTBOwuAgWda
	 yD+INKTZeUInTKKpYmDlElpwFOAPjOtD0AZOmRSYvTxX2OvthB/spB5N9suXeF8VjYlBu
	 nxxrKRKf9O82d4gjzkdaZeIaDM6XZyA1RkHxTSo0Wh9Jn7oldXGOyuzbIOgJEHcGsclVC
	 87KJtK12Hj4CsPGyKWDXyUcUvK+tv0AS2LmJswf/QZRzamUk+vOctlQuHr/G/MouPMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q8qhsO/p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED73606A32D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8qhsO/p
Received: by smtp.kernel.org (Postfix)
	id 408FE1F01569; Wed, 16 Dec 2026 16:32:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 293811F01565;
	Wed, 16 Dec 2026 16:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438729;
	bh=KwKNNy7gQMGh5iME08lP/1abrfXv6JRUEvJFapPJf5Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Q8qhsO/pDDZ3P3yIyNlOXc53VvhpWwcz+Bi4HoRNcDssl8tmyeKVuNHSk1t2apsOh
	 WpaKr5vVE2kjEDP7h1m9xrWtbt3yacmr4fN9IACxVX2+lBQB4TD4IpB3LIun+JMXzD
	 kYCjgM8serHOvHajXJXSXQdtSlpyQ1MFQEz9yYKk+hJ53P0eCbRdc8wQrDWQ1pCp2P
	 240m5J2YXKXCfpi06IIcoGKprwVpKR/P7XObjEpEXsd+uxrmVQ+/606fF+kbhNIH86
	 GGYvjXw6F5NQMuWiD+8WXZgxixPp5J4W7/CoMHuekDSiCEcbJiYphWej8OWO7sD55u
	 FOt7YSjtqr/Vg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB253808236;
	Wed, 16 Dec 2026 16:32:09 +0000 (UTC)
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
Subject: Re: [GIT PULL 4/4] RISC-V devicetrees for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743872764.1764740.1864020450599156630.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:32:07 +0000
References: <20261210-earthy-zookeeper-69b72fb56ad2@spud>
In-Reply-To: <20261210-earthy-zookeeper-69b72fb56ad2@spud>
To: Conor Dooley <conor@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 23:39:52 +0000 you wrote:
> Hey folks,
> 
> Last patch here I only applied today, so hasn't seen linux-next although
> I assume it will have by the time that this gets pulled.
> 
> Two new platforms and relatively little outside of that. The jhb100 stuff
> misses again this time (still no clock drivers landed to my knowledge) but
> the ultrarisc stuff that missed last time has arrived.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,4/4] RISC-V devicetrees for v7.5
    https://git.kernel.org/soc/soc/c/e5c36aaadc09

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



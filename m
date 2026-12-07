Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677214;
	b=vQWV5A2s/kN9EsfXSlRTLV+4vDq725b3WEz+tsg34j45k4jwm/eG+hqsNh+Rh37aN/cx
	 9QJOsRNT99WsqwifRnVckR6CzUDKQXSECItykaw81kkrZ2kypGYyKK8WbkJLk8b6D/6xp
	 MOK854H3jyEtayQAbh0LRh3yPi3WSyC7HV6Rk0zCOfk7N8109QU5VObP3E+mkCpxUxcr/
	 +AJa2jEmyLSEJrNC1b/AeShehi8kIOQ6DZWaKzIRtuviWrAiF/1vLXXG4OXpPoXLmHFw8
	 GUM9RHzNMJQVOSQyDpQpipvAjIGttu5VPTLCcI+xqw5zeag6jXSYfyTi044+a92OUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677214;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=+lbpI5Rijl9DVL7ZNqLwvM2teHqEhc2D5TphNPVPvFE=;
	b=dOj8dTf+E6H/YR+gKT+xdAbC5ni/PsXWRQz7ZV9fxZ1dr3HPfNp+mwkvOwfHdmZBACF2
	 SRkltZ35onLwkIxgIICs6d68smUlHDndIhCBX4ChofwWb/RDFWZLYXOCW+x2moXAzbAQR
	 rXRV9452dyHRR6uHn7lV2xwSSxlpsn3kyloccIyZz41qf+xvNmuLZoiIcVOMLTR/cpwok
	 pEggGet0YxA4KKoT+RUP6o+K7x4bzdY7zQSzPRIT9I26Py1C9AxKhQtDWxKfWn8vKgpNY
	 PUS4AIjftztuqW6hGKUC++09L+XYA9RYrVFHjXr9FJrwCI1sIuNFhW1CWQEW80GrRgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U31FUAgt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDAA606A339
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U31FUAgt
Received: by smtp.kernel.org (Postfix)
	id BCF8C1F00A04; Mon,  7 Dec 2026 21:00:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2E3E1F00A1E;
	Mon,  7 Dec 2026 21:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677214;
	bh=+lbpI5Rijl9DVL7ZNqLwvM2teHqEhc2D5TphNPVPvFE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=U31FUAgtgL0GcBGt/NiPPtecO63wT9lMlssvswrmt1iX09dRmi07QI2FpOGgUQe7u
	 rZL/2lx+trgEohkeBPFwYs3JN7LY++T6V4sIdSkPTCRkSfNt0/FStNhTlF/HKEvQWx
	 PEYrbMccxaPhQBDl6GdQyPf105NSJkb948fZmdE6wZ9aYZH+bDeOOLXT964SlQkCqU
	 QUtWHNdcvouRMDcp1DFi5MX5gIzyT9BryfJQvPlt74I+NnRuDWlr8I5fObPJuEHw5T
	 N1A0ge5PSYHXa63dfAwkbMmglMXv+MHbRrqi+Kj5D7JZRzcd/YUwyROJGtKMc05iN5
	 kVTABla4O00WA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A2D380044D;
	Mon,  7 Dec 2026 21:00:14 +0000 (UTC)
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
Subject: Re: [GIT PULL] Qualcomm driver fixes for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667721339.252489.263814044323051874.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:13 +0000
References: <20261126192334.5073-1-andersson@kernel.org>
In-Reply-To: <20261126192334.5073-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 26 Nov 2026 20:23:33 +0100 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-drivers-fixes-for-7.4
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Qualcomm driver fixes for v7.4
    https://git.kernel.org/soc/soc/c/0f33b455ba8b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



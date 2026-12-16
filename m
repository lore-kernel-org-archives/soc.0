Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438724;
	b=rJ65d2DufhVF764ng9v9LGVbsphbGmXVoRQLARTqRGljkiSW9mctTcQxzZqElH1NaP7D
	 ju7Rta4ZvUB+Vi0FjQIdDp4d19a7sdQCllWebQwNw484+q8okWhzjBgUpDUkXDxni58Dc
	 3Wc7A+7iFQ6ur2Pn2ugT6Z7npXssMg9sJt+lxB2RFRpEtYMXliL5hHExR8RSmXSSw1LI3
	 zG5EgrBFyYykQmAphiNzye7j/wL8hFuzxYop1R6K5bYO0FXIEIbgulS2HhNhOL0G4Xwke
	 TjNy2H2x9xejRaB1x3w90N7pLvwqXQEuQA99Y78lmHFDcwvU7FNNN6IH1bjFaUzxkvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438724;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=aJZP/Sv/FoT27OjWg5iqF69r+MNgkB+4AaND8ex+UOU=;
	b=4ilwxpy6G9Q/1qxN0f8v+mt2c38AXNbWeCqVFgrdeLzdxqY0NrAIj3A2WWjUxKhwElfI
	 V1Qay71C+bWov0v000vP9O4ICCDUiMX3GKlfolXSNqCJHT7NxlloGRKZ4ZvRoqvaKkXc3
	 JOLMfsqz0yZgQoLyMTeTIn5Cdaw3zJ3dw2i/O6hKIpELqzXl6ypDYxDgin185kFPeqi+5
	 I6mNDcaH2TlTph11o/Mh9RFZ7eYtzylpC4bEhBG7hS6NoitKbq7KWBKh3YYQ31yhN1Ir3
	 IYk1fN7I/0NgGM+3uUZ+kCwznxlis/0A/ZvyIQed3En9gxqgtMMdPtfDD0e55ACte5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvtzMf+e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF10606A320
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvtzMf+e
Received: by smtp.kernel.org (Postfix)
	id BD6671F0156C; Wed, 16 Dec 2026 16:32:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58931F01562;
	Wed, 16 Dec 2026 16:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438724;
	bh=aJZP/Sv/FoT27OjWg5iqF69r+MNgkB+4AaND8ex+UOU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WvtzMf+eKlNHfCIaZyc8wbkKTNqWEibOTQpFSh+aEnjMvQMwOPW1pyXnOxjXEv5F0
	 rrS6C/a8S6fLn5D8hOhmbrATo5CuuPFYRfO5uYNQT1pwa8LdzxF8Tj0XOz3UMCl+eN
	 JZEsyQhh0glLy+U+CvDl8BuyaARwB6EwUpWpj5JtIJsjXFPafX733PjlPgPL9AiWwD
	 6crswp7sRFcQdy4Agv0W/rlZHzwqUErUN3dHdEiL3kDcSiGDvYHbAKzIlRzy5mzgAm
	 vW9/cvJfgTTacbkXOnohqp7eA4lbpg5U8LHdrFdMdmstJLnETWBwSowxWbN/qx4Q0H
	 FWyiF1cUvf8tQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96D2A3808236;
	Wed, 16 Dec 2026 16:32:04 +0000 (UTC)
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
Subject: Re: [GIT PULL] More Qualcomm Arm32 DeviceTree fixes for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743872314.1764740.11081047213069106736.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:32:03 +0000
References: <20261211040409.829149-1-andersson@kernel.org>
In-Reply-To: <20261211040409.829149-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 22:04:08 -0600 you wrote:
> The following changes since commit ae2005cea2e4f84692268e54199bb03f5c6f4558:
> 
>   arm: dts: qcom: sdx65: Align multiple property data (2026-11-07 16:00:03 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm32-for-7.5-2
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] More Qualcomm Arm32 DeviceTree fixes for v7.5
    https://git.kernel.org/soc/soc/c/cd3647acbe98

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



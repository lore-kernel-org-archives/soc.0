Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438712;
	b=Q7AkM5JyPSJL5dUOA02gNFJOWr1M5cPj8czMnVgiml29v4XlXN/RV7J3jhoEVP+jfakL
	 RBIy1lIch2gk73gw85IJFhKGgH84JmnJKmItsu55UxHNijvFEv4Poz0KsROszEjISdWn7
	 Jkrz970205RYH5m/AdQfekIMhgy2rFMGNxQU4itrsVV+GIkzqE6ob3aHs2h997bmlRcwr
	 nYJinwrRXW7bfyLUwE1O157vjwpNtpm02jNkVlK0+3uQBWDwOvobWP40YfC2fUhnt3ZDZ
	 XLGmMGIprfB6041OgLfJyMfiHMjrCYEfXIcSumEdGklpYCCS+Wkq06az7A2592do2yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438712;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=1DMkftBoVqKkC4jPwke0YNNRTVzVDl7VTVhy8xNCBjs=;
	b=bkmr2ERyQYkyyewYrVhXSCakct2iGbK3isw82BfwvhLZDO5GiJb6aFSDrSfdSfQtY/Cu
	 VUmJ8uMQD/07qtZd9EcuTD32FICZ0De6F6hPjqp/x+5tOfzfSeZQ+sl5yMwnuOz8ZyyPp
	 z49lyRosZm2oxeFMiI3fzMOMpGVA+SVV0+19GPhpAdvfxdkqHPAJ6ixf2VERdqN4hgwMz
	 z7Y+rmxRPlTKpumnFZRhQdWIQdm8/oFDS2JA79+I7/K4QoCsAy0mkRztbBmLSNciMZ1F0
	 2qBJr20SEP0wiGs66cBhN/R4M7kd/8ioMMF+reLcLKtL/prMZgWntmOoa3t45Yheolw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZDEzxIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C94606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZDEzxIw
Received: by smtp.kernel.org (Postfix)
	id BB97E1F01566; Wed, 16 Dec 2026 16:31:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36201F00936;
	Wed, 16 Dec 2026 16:31:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438712;
	bh=1DMkftBoVqKkC4jPwke0YNNRTVzVDl7VTVhy8xNCBjs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VZDEzxIwC1TnjXmc6IgnvKejKkZbxPyfO7gIbnMqbZhg1TC9Gh+eac54xxfqY8+Mz
	 yte177V6QjKbK7pBTHs2SUh2vGr8oV7qoX/FtrnRJpi8aBkLhL9xFnnj0m5dqDiQpE
	 khNHmH5Zo1FF4PUXLjNq/Q0HX6ALy25DC9xQaUqoGinmpgmJgdoFsOtwWQTnTTbR8q
	 WSTzgSn21KsbKELTPV6ohVX7wkO2xNBpFZ9C3LIGW7GfOn4kNzw7a5qfQtmct0aiIw
	 PlYMKYvLINSifNS6iqT60w7EuAYHawT4FNNO3efZt/+Dg9dYpQ/J/vcQtsq6w9BbyY
	 f/rpNsKu5o41Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BF23808236;
	Wed, 16 Dec 2026 16:31:52 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/2] Allwinner driver changes for 7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743871114.1764740.14355683083278954893.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:51 +0000
References: <axroy3xDDCfHJRFT@home.wens.tw>
In-Reply-To: <axroy3xDDCfHJRFT@home.wens.tw>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 11 Dec 2026 02:00:43 +0800 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git tags/sunxi-drivers-for-7.5
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/2] Allwinner driver changes for 7.5
    (no matching commit)
  - [GIT,PULL,2/2] Allwinner device tree changes for 7.5
    https://git.kernel.org/soc/soc/c/6b0baddb9377

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



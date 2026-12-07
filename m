Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677232;
	b=WlhNNfMeUTb6hW3RoHftNRruJ+F0kDm4o2aZ5cHR3ATq16LqhdVA1L3yJcv06riFjwME
	 BDk1gV9angw1SRNiyqFeMfqvhyh1BvQCC6NhNAHRXQXGNyCxoHUlqWd9qh6n5DgYaq9I8
	 4Rj1RLmWFLfd0cfqUiT0lipqLTb/PvmJyhcZuqI693bQ+93dVPBGqhLW51FgDhh3RFhYL
	 bc05+dyDMi+ah2lTYRMHqihLQdpGscKCWxrTKj/NQWLqLoVfWEthdu002fFal7BCWRwus
	 G+d1980xUoFpkNSfVAYPqsQHuuhl92fjxHO3bnBKjC08K9XN0lKjqsC72RxA878XlVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677232;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=2DWOQCouysRHPPz+LE6GgnfUyWfsxAfRVXbald2xY2Y=;
	b=qvooMBuvQ7jJ97i/yTxC4XUG09i3j80+Bv+jLmHsnDEVEI8O3j8I0YaansJS+iMqluvN
	 itFIx81ZQkPgoZmAfA69hjUy4r8QHOwp7NEIqaDwNPpiDrAxgqK2LbtIA4K48UOxqHd52
	 ZuZEFV34rnROwUUzmhT09aCU7Bcl+3z2TM/Shub2/gDV9dCJwctJffiS9bSC8B5UNQt9v
	 yHpZL/mwktPT89G/CSDvm6pGEY5VuYOdk/Y67jojyT5TGQ5TAhNsVXhtzsHLS7InU3N+/
	 lrJ6kU6BHtRekpbVSgkFDpmrz7//7sJJhnt90zneKnW/L/+bEciSxqZhTCK9hI5Bz7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bog/WP5n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C55606A33C
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bog/WP5n
Received: by smtp.kernel.org (Postfix)
	id 3BF2A1F0093B; Mon,  7 Dec 2026 21:00:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259E61F00936;
	Mon,  7 Dec 2026 21:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677232;
	bh=2DWOQCouysRHPPz+LE6GgnfUyWfsxAfRVXbald2xY2Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bog/WP5nQ5hE6RzFo5Tvt627gCSunyAMetyGJJDSAfdgOOKgnHn2bKfxj22oyZY+Y
	 qjEIHeXCFe3AffhQ9MHRsUwOKAZcJKVwmlXAwdhb41Vt2aLc8RDreHcEb/3aIeez/+
	 qRKUj8OD7Wg3ViZz7XeiM3Swk7hMbFs+IhdJuSaZhmDIu3hpyMLgQxH49v4fZ6ciwT
	 7XyvvMFSZtblMapYY1bYM4zGuDcIiC+AdBvJvAbL0gwaVrWUOYg5uSCYbv6uWyeQrm
	 DpRYmAUXhLrxpZGE9wKquMviYkNoOZIAVZj2FfV620N8x8dvUrkHcLOFzkEZtLN2k0
	 K66NwFhHu/UJQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C961380044D;
	Mon,  7 Dec 2026 21:00:32 +0000 (UTC)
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
Subject: Re: [GIT PULL] Qualcomm Arm64 DeviceTree fixes for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667723064.252489.10350659688671718576.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:30 +0000
References: <20261126193202.6214-1-andersson@kernel.org>
In-Reply-To: <20261126193202.6214-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 26 Nov 2026 20:32:01 +0100 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-fixes-for-7.4
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Qualcomm Arm64 DeviceTree fixes for v7.4
    https://git.kernel.org/soc/soc/c/d60beea5799b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



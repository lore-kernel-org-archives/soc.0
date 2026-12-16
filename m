Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435044;
	b=QWuNT3tdnGnr9mcQX/pw1bsHOBZerjVGfzfEyhi7FTIQ9fhP3IEK8LxdQU7rOp25fWxO
	 7H9ZvuCquOdopv7XCijDN1gSBp+WqawcJ7cQIxlXubyWzYxU2LE6lH3poG+4xvYFmSEdW
	 jowBaSaI35r8/+nAMF8qziKc1tl101fs0qLmQ8TxdfsJU2vYofR3fQhpXipHqvoZi8sRo
	 Bg/W426PFC7UzMemQ4g0B8MKRccHmHQxgt/gY9C4UDprnIx9pIOeG8Mgnjw+nThhn50oe
	 Clqds0zJEO3wOj80Ip/OSLASO2eHEe8XzezfqMITvTz8cb8yHx9+wvATXVW5W+B/LWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435044;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=VgvPGFE4WZR6y058m6QsnVwMn2d3Q2UnjUvelpWZacg=;
	b=ypByhY37Zxotf+eL6ttH/pw59WZEeVnnpInW8qs7v/YqUbzYQ/a9W27WkfVkmierzri7
	 xB+B0iis/OhNYIBdg+Ip4Zv0AeFjWTSXhPzx4lOFfd1QlVshKxphWV9vN7H8ml6aluY7c
	 0kA1sSf0ekLz2UCHFsCfVJvcCO5RxdEgjuo4i6EtHv7rloYCRA5IuuJGjbgbcvYnG5pbO
	 n5LONIVb/7Wujy9/98/TXnemQrq62NC6etUePWWsH3lF0edYVa73G7PiQrbDW1thLRzAp
	 m/egR2sBqOR3kKHTcff5OvfaoL7JnTiR48rs2f3GIALgbyyjVWZphGme9pToVYmtcFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZrD2m1W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8842C606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZrD2m1W
Received: by smtp.kernel.org (Postfix)
	id 7B8AD1F01574; Wed, 16 Dec 2026 15:30:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650D91F01570;
	Wed, 16 Dec 2026 15:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435044;
	bh=VgvPGFE4WZR6y058m6QsnVwMn2d3Q2UnjUvelpWZacg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WZrD2m1WlkX3w62Zn1kPHgaFlYrexkGscWAWf62BF4gMb/3CT+yVbdiWHG/4DO17O
	 6jBjtATZKFEFn1vPw/0KLy3jgNFFabtbJCPZoBwyBAHu3VzOvqZldkRr//mwsaBckl
	 gk2shmDLKiIFULnwahUKgF/J/TZhKnY9YnMrfQsp/K8zWRrDQvmwTN0fNhTJPp8fXT
	 gxiH2X7EBYABBdkqamvuONYVS573TZ+LuF3ExtSv7P3cw7c3FDvwBos0fSMzME7KPy
	 dbBp2Nhnxu79ySYzLiRDk6ESGgTvJrtRPsg/FwcQpufUMJyxGJ8pZPWh00WZUZxqrT
	 Odgjj5usYMwNQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599D03808236;
	Wed, 16 Dec 2026 15:30:44 +0000 (UTC)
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
Subject: Re: [GIT PULL] arm64: AMD/Xilinx SOC changes for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743504314.1240647.605770161104914864.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:43 +0000
References: 
 <CAHTX3dJ=XT=G50wTq2J8HW4nXUS2SyRmSVApPxw0QfSuLy+SRQ@mail.gmail.com>
In-Reply-To: 
 <CAHTX3dJ=XT=G50wTq2J8HW4nXUS2SyRmSVApPxw0QfSuLy+SRQ@mail.gmail.com>
To: Michal Simek <monstr@monstr.eu>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon, 7 Dec 2026 16:42:32 +0100 you wrote:
> Hi,
> 
> please pull these patches to your tree. The main part is to divide the
> firmware interface
> into small pieces for easier maintenance.
> 
> Thanks,
> Michal
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] arm64: AMD/Xilinx SOC changes for v7.5
    https://git.kernel.org/soc/soc/c/9a05be5408d3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



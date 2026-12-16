Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438730;
	b=XIziqcI5BKp3ivL9VeczpoBoVEGy9VIKpWZ7aqaKm4swObs+uHmstn/85VCl75U/PXu6
	 suII2bps+6WNIzGY2JnCKSlR4oxAQRKLyjijoFLPuTbfQmZpZ8JZSJsrKpUEshOqUaquR
	 hoFFPP07ufs8UnOgj29n/1iGFrBmd1M7b1PFOmSPmEJjcu+j8Xt6u8yYTIw+oGubCjaDg
	 34RJTeYDAzZj3QHm3jGvPHKuhlvXzIC9Gz9pWYuHv2Lk7CRvklKjiNNGqdWVuuewZNgIC
	 hFxr7pBfAHQWqu9SYrxHKVHQo5SJ00gb+ytP5vSrRkVp80oj8iBw+uGdO/9DcmnOYxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438730;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=28aA7NhuVYYis+BBbolACVMxW+MekBHsgl2zq+4vAvI=;
	b=KI/+iJcvo6ysW9Bv+SDRAhtAy87Nv+6Qc3EHb7sr29QCkdNEyc9h4X6s4SCasQ3h9Y0G
	 qrc7vlaGIq8xEIZoUOmVfaHfm636s4TjImlAOhalzp/QOIAFWi3VZ5cW7HF9IXjpfb9c0
	 35WPc0LxgL27V4uwbhJFwkdCs3h8XBMLjDd2JiFtvJgqONgHtzUeqENZmF1nvZDtfXoYa
	 GDXfhRkt6IFW1sqN1i1pqH7UFHc7uc2Cf3evw4/gB+eNLuwTtN8KzJ1QPRYatcE7p3TJE
	 LpymB7qRXjrHqen96CZP+FrIBuMahDwgMdxZ3r/lPiR0wv5Z/xKLYr/5nJZ9yX0Us5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuquOKlJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B75606A321
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuquOKlJ
Received: by smtp.kernel.org (Postfix)
	id BA7AE1F0156C; Wed, 16 Dec 2026 16:32:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27591F0156B;
	Wed, 16 Dec 2026 16:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438730;
	bh=28aA7NhuVYYis+BBbolACVMxW+MekBHsgl2zq+4vAvI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NuquOKlJA2buH8iqvB98M7QoyOM11szbVayX0fT8rPapG0fugh1W+H65/GteQtv1r
	 tQDezlqklgtge9DE7r//cKsNe8epy6gdncW4dmFXb+qx0hUhIEzJ+41Qx/ouWkHkay
	 Ihr7ieAsiwCNKyygL2aJUfhRzunQ/f5j6gErRQTbij3x4Tp3oa6gjumorPoGI/jpgv
	 OeRcVWElpQCrkTMN4HfgAZqjNhoj39X09iSuem0QDwuHe6xn/HMbH4mOihucqtzyWZ
	 GJY+6Mwh43KW313J08cD6Pt3cWXOhjG6f9EJglKLd52Pl83C6VW9KBsv34Oj6rTlwK
	 Gu6SVYWXxCN3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A583808236;
	Wed, 16 Dec 2026 16:32:10 +0000 (UTC)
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
Subject: Re: [GIT PULL] arm: dts: SoCFPGA updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743872914.1764740.1551482628177135766.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:32:09 +0000
References: <20261204200723.3832792-1-dinguyen@kernel.org>
In-Reply-To: <20261204200723.3832792-1-dinguyen@kernel.org>
To: Dinh Nguyen <dinguyen@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri,  4 Dec 2026 14:07:20 -0600 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux.git tags/socfpga_dts_updates_for_v7.5
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] arm: dts: SoCFPGA updates for v7.5
    https://git.kernel.org/soc/soc/c/c405e74f5ef4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



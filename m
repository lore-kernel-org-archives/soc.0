Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529841;
	b=mxpG1y7Vd8QYxe+3ifF2C8Q2nBQfDgPVnZWucZP9uGkPqnFkX2+vvPueYJMZ9x7+9h81
	 eUt9JwLueI33Wj1Hq+CokDoPBWdRXee/G/aMHmNOpBiWXqnHlsP5i5b1L+g+RNc8g29Yt
	 6LArUadysRWtuxgabMIFgQy26j8LYlnpDPSd8X/feDHFTqfZCGw93RDVNNbvOIX7G76qP
	 sWTyVzELQaXCZ7ue8Szf5xzgBNJ7ofSKqew4vUxdyTSmImCbWeLAD3DuK0S5s217Z5V/e
	 V3SH0H1mfMZ9v1eFaQyzNPpTonYDDSaEcvVqNGbWL2yRLHyCUe7oUC5O7x+Bw6orjrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529841;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=UTv/YvsYeZqYXgBIksNjeqIyBhBa1OVQCDGjXwNFWfQ=;
	b=chf7Aa81d1EKYI0z7zLAnI3vNg91FU7pfE0jpSqyoj7lkUy2BXAWVB1NQ1Zo+glrEVvs
	 H4nvK6dcrZeu59MqQXcGt/yQ9iaQ24WFB1TcdtwGMCFifx3bdAWyfcuzjJh2AQloi5OAI
	 IO3bys+5pqUY5TMLOk1TwWx5jge6GcSTBuN+WEngkjaV68B2eARqCNGA8tBeio6Ke+6RA
	 6VG9afDp3otprYbDm75cpdIDyb/VG5lFdLiCglWogMiX8fIR9Ceq6WUCjr1NESw/PYkOp
	 n+3WZL/G81x58Wbb00XU6UbyhlAoL5Q2AIS+2do40a4t/csh/t57Zpnraimvbro0YXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJBjft9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE672606A31D
	for <soc@lists.linux.dev>; Thu, 17 Dec 2026 17:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJBjft9h
Received: by smtp.kernel.org (Postfix)
	id 9386D1F000E8; Thu, 17 Dec 2026 17:50:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C4501F000DA;
	Thu, 17 Dec 2026 17:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529841;
	bh=UTv/YvsYeZqYXgBIksNjeqIyBhBa1OVQCDGjXwNFWfQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AJBjft9hnIrJEe8fyIcKzHnCh5c407SkvOahcLDABxX+O1rXs5WK2oiyO30bNVlw+
	 tUVhm2cnWwVYqbhw7DYD3ufKwcQTNJyltLbFrgm08ATjlBZMI+f5htFUm2qQHD2gyF
	 39ULaa0OF35TbS+q/p8r10WVG2nnAxvXp6ZsoHO2XpeSP8idTmtwNHTjVLd0qy3ka/
	 XyfpGUwDqoEhHVW4eYZ3DiM8yRyDg7WdZR5D+f6QVDFWANOwmhOA8AfqJkTOs16Q/V
	 58If0CTkB7t3wctj/l7onabDyod9p3MPrxyyEAnGzN9hopmjxyrqHUpeFgibGUxlH1
	 v5ApEek6lYHcA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FEC0380823D;
	Thu, 17 Dec 2026 17:50:41 +0000 (UTC)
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
Subject: Re: [GIT PULL] nuvoton: First batch of arm64 devicetree changes for
 v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179752983998.594610.6484958757812784313.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 17:50:39 +0000
References: 
 <740a32b8d72393b93eaf0c5aa6942589358d7684.camel@codeconstruct.com.au>
In-Reply-To: 
 <740a32b8d72393b93eaf0c5aa6942589358d7684.camel@codeconstruct.com.au>
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Sat, 12 Dec 2026 16:56:11 +1030 you wrote:
> Hello SoC maintainers,
> 
> We have added the NuMaker MA35D DTS from Miquel this time around, with
> some other smaller additions to the broader MA35D support.
> 
> Please pull!
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] nuvoton: First batch of arm64 devicetree changes for v7.5
    https://git.kernel.org/soc/soc/c/a97bf0738539

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677212;
	b=0pPVrpwM7D8yaasRPuScRuIRWUY+zTzoYaddo23qoUhQ5UieJv1P0yXYZztZRAbX3e5Y
	 GkpZYqp2ge9zXchwLdcw7DrjpiauhBYJ9/4V0iemZOT3f9TgoyrYwWSSZGUw7JIYudWBL
	 SaVfELTK+Cy0p4LOwunnafgvGWJ0YxSERhPK3IWMzqufXtqGdSrwvr2F7XzmGkCKTHhBa
	 KrvGXe5QA3nB+ZgurbEq2Rak7xieeqXTeXJJUG0Mm87IG+IeUTO2B/ZCup7jfw5h8MDAk
	 8FCxxjvJ4e6M3RY+r4+3s2C7NHzi6tP6/0vU06Vtmuim8B1vt4od1DOo1w/zjjCTNQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677212;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=Ne5aovmc/CLw68cyKLLVPd5K6+QyjOmiJDjDjQfXN1o=;
	b=K6zbxW++nHmgdq59Xahvq7JcyPKsRVkDvTfXw9I+bCoLsnl1INx18lVkqGKtz2mhBOym
	 KqjNfT9HGmyyusgFgetwDOfkIe5Swif4SpemeRN4LKw7kGpQMQ4dcDSNhZ/4GPZxCA+5I
	 OYqb4iq4sPRlbc7EtJqAykwpqvkaUVkLoyE5mpraZvf8FNjq6eZu9LiodD29hzb+k03J8
	 p5qONJNrM3RiIPVfXo7Ed2cu9879t6zt/qMPBvg9V+CTVNtG2mWLbNTU04igUJNzFAsEw
	 SRPqO79JlsNzO5Cwfv8Qer+6heM8XGA4s/+ZO7r9QN21glRrrqp2UuYRkTTt8dfbLvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSuME+Fy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8FA606A69C
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSuME+Fy
Received: by smtp.kernel.org (Postfix)
	id 054021F00A1F; Mon,  7 Dec 2026 21:00:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E218E1F00A07;
	Mon,  7 Dec 2026 21:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677211;
	bh=Ne5aovmc/CLw68cyKLLVPd5K6+QyjOmiJDjDjQfXN1o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JSuME+FyvhHflG3cF5f4k8H8EYV3+CQcd5/I3YmgNHSJ4CdP8v4w7m44McfthyZkZ
	 57Ryqie2IuffMKGA6+DKOXJ902eoHUKbSXU4qupqpkTqodOQ93R8jqZjkvuTJROKaI
	 fiGybPGX4jK2ejYmGZbBmLs+gdZHeKXmv8xHHRfKXdnSwDA1YzjS90NDrdvZRKDlzq
	 RneTyi60sUqL7wYWjjMiHSfF8bmqg/ED6RrCJABvHzXkMEEkZLgTOwl/aEh81pSFD0
	 dibhno8SFItPBs8Rsv1+lbGmKfCkAf/pPDKSRJLA0uilJy8TPzj74Ell10P/u+qwPe
	 88Pr8tnG9EtHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BC1380044D;
	Mon,  7 Dec 2026 21:00:11 +0000 (UTC)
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
Subject: Re: [GIT PULL] QTEE fix for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667721040.252489.6644749313871816726.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:10 +0000
References: <20261127104759.GA2747365@rayden>
In-Reply-To: <20261127104759.GA2747365@rayden>
To: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 27 Nov 2026 11:47:59 +0100 you wrote:
> Hello soc maintainers,
> 
> Please pull this small fix for the QTEE driver in the TEE subsystem.
> 
> Thanks,
> Jens
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] QTEE fix for v7.4
    https://git.kernel.org/soc/soc/c/435848f23dfb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



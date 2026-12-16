Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435048;
	b=WzSIk6jMQ1CXu8CjXXttRo1gvN+5bQb5G5e2b+GmBkfMIRsPPd1t7SBqcmbhNlG4JmLZ
	 ek/+fc3XtBKb1zeAcHxr5CHVVVYwZmDATZD9uZsB83zTdCFD9/lLjyT37MhzLoCgURGj/
	 n5Ch3wpulxEzf+dSLF8KrhIHTb7GNe/n8yIFx/ERHbdm7HT9rmp+3/qpM5Icm/PV2ifgO
	 QEgb+K0VGfJJqo3iPzU8EuErTKjXtIhef/n5k6RyjRWAx/wOBUgjw80/zKrxMCFwGsKrf
	 MrnNrSQZ8ipAMuIfu/rtrcNSyADdlNNx2DuA8w8TVw79o7Z42/ViDZx8ShwUqps5BRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435048;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=yXLkVK8H693cVK9a6CGvhJyE5UadkVIAqF+r9HWz3+I=;
	b=B+5DCqQAhed94DITRCuIB+tsiLNHZ6UsLLEQDx+oZY9puQdYJiT0H89BYNKJYYskW9nK
	 2mK2udH3gYzHD2iJEZw5Cd+FkCHelxtoquqNIaOZ36gURcARdQMxMLOkbOZ7rZT0bHG5G
	 4FeVwFrBXyGW6WeU4+TxMwUGfRu2Pw7eZeEmweKatBZXpMXoofkTPOMGLJHs+GnwJnSyy
	 9SxjIvO/dtOLQSoC8BZlAVmiJxoydpHXCesZ5cndWb5+6f8Xh++IuXHbqnAg7ZpyNwmlP
	 Hhx4BUI1lRmqjQZqO84yH3C/KBo/jWr86jpuNSqwiHNt22mhLz9MKryb7xvYppmrPDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B97XAsMF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D74606A322
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B97XAsMF
Received: by smtp.kernel.org (Postfix)
	id 559AE1F01562; Wed, 16 Dec 2026 15:30:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F1191F00936;
	Wed, 16 Dec 2026 15:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435048;
	bh=yXLkVK8H693cVK9a6CGvhJyE5UadkVIAqF+r9HWz3+I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=B97XAsMFDIopq9WY6479hf+WBR15CnFgX9b3areAJOiKAWJkWoXRbzApAxe6B5Nji
	 l01tynFhycnx+7dTv2neqlOk5h87D2trRzsyC4MLRsCX94EXYy/ZbD8wu5EYox5OZz
	 YgeMsBgH0h0/tMsxu44M49DSx5al1IiswznNSTMZvGYKH9EU5HTOz0f8LON57N5vtF
	 qwehXZ7f/mFEBZEvdAhygM9gdhToQCQenbtJAeZPidrCIbpzrHPVUPC230/Tm2vbVd
	 o213bLCelcfEGsbVuUggwHlpeooHQMcETnhB899wJjvfjg/VNyjhEu+uAdZiqkYcM8
	 CbAN4dMrRHKgg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 355713808236;
	Wed, 16 Dec 2026 15:30:48 +0000 (UTC)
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
Subject: Re: [GIT PULL] soc: drivers: OMAP updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743504714.1240647.10266522165342856918.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:47 +0000
References: <7hzeugn927.fsf@baylibre.com>
In-Reply-To: <7hzeugn927.fsf@baylibre.com>
To: Kevin Hilman <khilman@baylibre.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon, 07 Dec 2026 12:13:20 -0800 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/drivers-signed
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] soc: drivers: OMAP updates for v7.5
    https://git.kernel.org/soc/soc/c/c1ccfcdf82e2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



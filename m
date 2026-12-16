Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438699;
	b=YMP9Ty3kKPG6FckNgA/yMlhmgjDIQg1JXxRKY9k1/ihVUi7gWKqpH+u61WRWMmka8jZD
	 iQ4CGG5BDbqCteo9Oq12pNwbJgvVpXlzzHrWZsg7rdjCUscxdPrOnUyttNWu3rrGz/tjt
	 tN4dBVN9y3u77m3OED6dUU/b9m4BTqDhfFQWtt6eTQB3mpNhsmQu3rFNkNgzmWdzasuHW
	 hJZvaYsLUJUe9iecz84cwYlNPUHT4VM06A05BsjFhCtdkK3QSoxNwPRTxfXuT0KBjGzkz
	 KnfzM/asv6oOSMC20TA75Dt23AT2rgY8P97t3TmriBMWMDHdXwXPHL12K0ttSiI21OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438699;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=/sStODLYZ61vfmV7lvtUY2yIyi7hB9NVWchmrkgaEi4=;
	b=4uLUvhV385LZLup+jZZMLTPmebQBX2/QBPZbyBBrdT9xz38OWa2xXjYRK2+7ddrv9TzL
	 +mr5gQ35FiIOREUKW7PsWQNKg5lXkDD98WFYLmrLd/pxah6KVViHwLdhZGI00GeijFTxn
	 Y8OkBD32P8Isx+5rMEtiPBaft7ik0bhI5JgRmFpkNQyzl3h5zPZDW/YKGEOVLTBUTMOYP
	 lXqjxNAXR3Ez1w9Q/ScKWZbExq0HG56wMLwS6miUiJ6x9beB9LkYpAD2DC+ATNCF0qS/u
	 vkK+Y9G6ndIWTAhadVgz1Nwy4wbKoj1WQ5zqO1Y4c66Se+G5Mc+2RieJD51TmflaVXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kscRgLrx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564D3606A338
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kscRgLrx
Received: by smtp.kernel.org (Postfix)
	id 407D71F01565; Wed, 16 Dec 2026 16:31:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E7F1F01566;
	Wed, 16 Dec 2026 16:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438699;
	bh=/sStODLYZ61vfmV7lvtUY2yIyi7hB9NVWchmrkgaEi4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kscRgLrxrYwSedQ/o4e51RGpsSXR1G3qnVq8m77BjSXqSMZP0HGTFbL/1d3i0jEqK
	 rKxuouR3jVaE86nBOCR6O16qy5+/NqkwH6KkG57uEXoqa9OD26OPLHWWS0tWgMTQgl
	 SS1ymZpiHnAnmy8KNbuB90b7Bq4RO4d3x7zbPpstNNXkmpWzSXgVQsohTSy1cyfhiA
	 WCOZ0CedOhtaCmdr2ur66fZiATwW8snj7EUWRhRxtFWANKyCwb65Ac19UIxE8YKlqb
	 QyAMj86NW5bjvfmSNJTtbRZdDqJzeGiGcaMoQRUZpij6g5NjectlecUqOLTnszfysA
	 yjSB9WGz/wAzw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C96F3808236;
	Wed, 16 Dec 2026 16:31:39 +0000 (UTC)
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
Subject: Re: [GIT PULL] amlogic ARM DT updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743869764.1764740.15809002045453907340.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:37 +0000
References: <c2f3d02f-a10c-4fd9-8045-0a559a2d4c4f@linaro.org>
In-Reply-To: <c2f3d02f-a10c-4fd9-8045-0a559a2d4c4f@linaro.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 4 Dec 2026 09:21:46 +0100 you wrote:
> Hi,
> 
> Here's a single Amlogic ARM DT changes for v7.5, adding the proper compatible
> for the dwmac IP present in the meson8m2 SoC.
> 
> Thanks,
> Neil
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] amlogic ARM DT updates for v7.5
    https://git.kernel.org/soc/soc/c/b17cb186b309

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



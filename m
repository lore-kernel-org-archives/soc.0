Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438702;
	b=H4f7Cioo1kgQKNDGAURzwOv9ZA5CLD3Xva85iL5J36E0LDfu1BbTauu8lm61G81xr4KR
	 3SfnX7mMaRkrl7arg7j7iYiXfqgG7TzFnnTkOJMxQkFnkZAB5cMko1L8UjUw6/EYg5uyl
	 RveCvenIRsqAkjouZYPepvrxUc95DhC80G/KluG0Z0AWgU8wuKWecVDqI+DXTQoQscNp1
	 VOn+hF4H2YBiNOReg/uLNLpQLGgxhoPSTcuNW0Bh/YJA0aBwS3XRDbRyv8flz8kdFQi7L
	 wIemOiO3MXXE62o2q4yZcUzueix2uBvoE9T5BudfY/Oo131547GRBK+WZaub+MtSwTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438702;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=87JpRfRDXTFU5QdroghLOZjaR+GWnCKz/T1HZRL6++E=;
	b=w8NCkLP2Ywo1tWLCx8GPhfZZFRkrHOEZw61XN1ycTaq037hbbTyrYSeOLWJdnRqFCXIb
	 0VKiYOO5ahsRqPoEa/drwuFoVGlrMjbVw6RJD3NE9Ak8yxubCd6pH+/FIrWGPMRPaBo74
	 DRCH9quXJfPJCsrOgja7VjY9iy9OfDEFNB9pieZFjbr8xQ+Q8nxVL8m6zEoKDXFlVzcrs
	 6pdvyZ1YqJAhWzvPWdP+rXv3wXsL2CtKjvA+OwZxtgVyFlr0HypcIm2txR7wZUGmTFHjs
	 TxBwxvfrKJV+Tr8RYVVD0QBn6N8tTebmYBb1h5wXojQbmTmHIeDxB7TyTO9AIrFfHDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpK0wSMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC32606A324
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpK0wSMr
Received: by smtp.kernel.org (Postfix)
	id 4054D1F01568; Wed, 16 Dec 2026 16:31:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2994F1F01565;
	Wed, 16 Dec 2026 16:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438702;
	bh=87JpRfRDXTFU5QdroghLOZjaR+GWnCKz/T1HZRL6++E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KpK0wSMrFPTgvh1ZMYjlDkNBa7hHiYEEaE2tYFFHv5nVVRsCwXU9L3muhk7Zb5plC
	 /PiIV6YUApUSEoWItz/sndKuHHdr/DgFVETP2uYP3KWQwDPrnAWZaL3csdVdL4Bk6o
	 MKwhDtWrR7rKlPr7dzfW9U736zzklcAjLO+lNlAhwp+LRdfGlqTbUFV2l36FHDCbpL
	 b4DzMhp/bpP70+NrMTDo8W+ztFkEn9U4rcTXa0FT0Sj9zHbi0UcuHLW69WYOo/e/1V
	 kOngjHpvrpeSjiVdxqCoVbcXrtNqGdzQK9Wc4HDKm9lTj7ADbFBpKDdhul1IP+938d
	 KKHzx3tzxZVug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB243808236;
	Wed, 16 Dec 2026 16:31:42 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/2] arm64: dts: ti: k3: DT updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743870064.1764740.180239840197328789.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:40 +0000
References: <69a38c12-9505-4e6b-a9da-86b993f2b05d@ti.com>
In-Reply-To: <69a38c12-9505-4e6b-a9da-86b993f2b05d@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 07:04:26 +0000 you wrote:
> Hi ARM SoC Maintainers,
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/2] arm64: dts: ti: k3: DT updates for v7.5
    https://git.kernel.org/soc/soc/c/3d05dfbc5af0
  - [GIT,PULL,2/2] arm64: defconfig: TI K3 defconfig updates for v7.4
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



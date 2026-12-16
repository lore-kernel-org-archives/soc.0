Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457214;
	b=CFNkf93hSUSWFOhZJl/h5/8BpHWPzDyw/OYPn/6/lFiBJ4QXVMGH8vDqX7P+R2Xcj5AW
	 iTTXId6nQSz+SFFcvX5nmsoRImqWyZ0O08wnZLadj+fRUpPpvDAtop2v3HpOZtJTp47DA
	 nKI4H0Aw00Q1n2KlIfWMLrXhB9O9Xm0/AjCL2ikqdw+j2NtL7Jx0Sajdpj0yZXWER3bYD
	 /1Xlf/IflHuSrGyETVAVLCsiip6G5x7L2ZNHo3bB74XFXfnnut8FvwaPWdR6Kbv/vJuy3
	 h4bwegFbcB5D5MGwb0batqR88R6iuT/ZN6WyAKm+D4/GCA9HK7QobjXZtxPpiOMAQ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457214;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=XOIFw2KiGn9QadVM2EsNVLMSiq8PzaOVqZV+Sb/TpGY=;
	b=NOqX7qjalLVfMI7ayTUWFQeOFHA54a/KYGSSjwgItAHMBwKLdW1jrAyGDo39QIcOCO1+
	 8/0L3Zh8MhdsYjB2DrIE2+7rg4IC2BnxKQRxcro2lgjdeR/e+YJJJgR8CoYpunnEUN/Bo
	 7W8FwvftYEGUPsDutjjVKIVshwWdCpPEWjea5kKPht1sM4HLetN6cSqgNDe27JCEy31m2
	 fEI6xf19xwfJCa57jdXRYjdCIAZpR8BL++Z9z1fzRwdMYieYrJHO0e9BxL8CXoiIRLdqR
	 tqz8sQJbkMT200QgdafV1BdYiTytsHKgntGqIdvw8fdKl9s3wIridBAunRWIMlU823A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XftfxrOj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAB1606A322
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 21:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XftfxrOj
Received: by smtp.kernel.org (Postfix)
	id 3E2A61F01565; Wed, 16 Dec 2026 21:40:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25A671F00936;
	Wed, 16 Dec 2026 21:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457214;
	bh=XOIFw2KiGn9QadVM2EsNVLMSiq8PzaOVqZV+Sb/TpGY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XftfxrOjqXIgHiGgixQkZIe7l7C+FeKEDSNYASfITboFWRBLdPZ/mU5k4lou3P31n
	 lClvWCQI9vb1N4nDmCGYrSXNTNogjwbLXap2cfYaqbcLcXGb+62uG84TAXQUyXuL2o
	 CZD7IHFR7ITrJMUEQ7Aqb/7qLZpilO60w6MoMlMFpOJS7f8xWNrKfXGvCY0urURscA
	 9v6I0duQH25sbZ3/MspRr0Hd1rlNx9GW3b+bQk5E0pokPO424jrK2CFK8IWiYv8/Id
	 ckLg6JgyH7Awjei/i8vexBe94tkCaKDjum+nCIqw7CgbQO1Xw6jC6WZeGwEHu0/PZe
	 mms0UmQX65C3Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA523808236;
	Wed, 16 Dec 2026 21:40:14 +0000 (UTC)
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
Subject: Re: [GIT PULL] More Qualcomm Arm64 defconfig updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179745721265.1947054.17088707806595542508.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 21:40:12 +0000
References: <20261214222435.1457879-1-andersson@kernel.org>
In-Reply-To: <20261214222435.1457879-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon, 14 Dec 2026 16:24:34 -0600 you wrote:
> The following changes since commit 0b7588cf614726a2e1ec445975d63813e34daab7:
> 
>   arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers (2026-12-09 12:47:46 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-defconfig-for-7.5-3
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] More Qualcomm Arm64 defconfig updates for v7.5
    https://git.kernel.org/soc/soc/c/e6553fd396a2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


